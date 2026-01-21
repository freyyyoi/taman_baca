<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use App\Models\Siswa;
use App\Models\Kelas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use PhpOffice\PhpSpreadsheet\IOFactory;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Cell\DataValidation;

class SiswaController extends Controller
{
    public function index()
    {
        $data = Siswa::with('kelas')->orderBy('nama')->get();
        $kelasList = Kelas::orderBy('nama_kelas')->get();
        
        return view('admin.siswa.index', compact('data', 'kelasList'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'nama' => 'required|string|max:255',
            'jk' => 'required|in:Laki-laki,Perempuan',
            'id_kelas' => 'nullable|exists:kelas,id_kelas',
            'nisn' => 'nullable|string|unique:siswa,nisn',
            'nik' => 'nullable|string|unique:siswa,nik',
        ]);

        Siswa::create($request->all());

        return back()->with('success', 'Data siswa berhasil ditambahkan.');
    }

    public function update(Request $request, $id)
    {
        $siswa = Siswa::findOrFail($id);
        
        $request->validate([
            'nama' => 'required|string|max:255',
            'jk' => 'required|in:Laki-laki,Perempuan',
            'id_kelas' => 'nullable|exists:kelas,id_kelas',
            'nisn' => 'nullable|string|unique:siswa,nisn,' . $id . ',id_siswa',
            'nik' => 'nullable|string|unique:siswa,nik,' . $id . ',id_siswa',
        ]);

        $siswa->update($request->all());

        return back()->with('success', 'Data siswa berhasil diperbarui.');
    }

    public function destroy($id)
    {
        $siswa = Siswa::findOrFail($id);
        $siswa->delete();

        return back()->with('success', 'Data siswa berhasil menghapus.');
    }

    public function downloadTemplate()
    {
        $spreadsheet = new Spreadsheet();
        $sheet = $spreadsheet->getActiveSheet();

        // Headers based on user request
        $headers = [
            'Nama', 'NIPD', 'JK', 'NISN', 'Tempat Lahir', 
            'Tanggal Lahir', 'NIK', 'Agama', 'Alamat', 
            'RT', 'RW', 'Tingkatan', 'Kelas', 'Tgl Masuk'
        ];

        foreach ($headers as $key => $title) {
            $col = chr(65 + $key);
            $sheet->setCellValue($col . '1', $title);
        }
        $sheet->getStyle('A1:N1')->getFont()->setBold(true);

        // Data Validation for JK (Gender)
        $validationJK = $sheet->getCell('C2')->getDataValidation();
        $validationJK->setType(DataValidation::TYPE_LIST);
        $validationJK->setErrorStyle(DataValidation::STYLE_STOP);
        $validationJK->setAllowBlank(false);
        $validationJK->setShowInputMessage(true);
        $validationJK->setShowErrorMessage(true);
        $validationJK->setShowDropDown(true);
        $validationJK->setFormula1('"L,P"');
        
        for ($i = 2; $i <= 100; $i++) {
            $sheet->getCell("C$i")->setDataValidation(clone $validationJK);
        }

        // Dropdown for Kelas (Class) - Column M
        $classes = Kelas::orderBy('nama_kelas')->pluck('nama_kelas')->toArray();
        if (!empty($classes)) {
            $classListStr = '"' . implode(',', $classes) . '"';
            $validationKelas = $sheet->getCell('M2')->getDataValidation();
            $validationKelas->setType(DataValidation::TYPE_LIST);
            $validationKelas->setErrorStyle(DataValidation::STYLE_STOP);
            $validationKelas->setAllowBlank(true);
            $validationKelas->setShowInputMessage(true);
            $validationKelas->setShowErrorMessage(true);
            $validationKelas->setShowDropDown(true);
            $validationKelas->setFormula1($classListStr);

            for ($i = 2; $i <= 100; $i++) {
                $sheet->getCell("M$i")->setDataValidation(clone $validationKelas);
            }
        }

        // Date Validation for Tanggal Lahir (Column F) and Tgl Masuk (Column N)
        $validationDate = new DataValidation();
        $validationDate->setType(DataValidation::TYPE_DATE);
        $validationDate->setErrorStyle(DataValidation::STYLE_STOP);
        $validationDate->setAllowBlank(true);
        $validationDate->setShowInputMessage(true);
        $validationDate->setShowErrorMessage(true);
        $validationDate->setFormula1('DATE(1900,1,1)');
        $validationDate->setFormula2('DATE(2099,12,31)');
        $validationDate->setPromptTitle('Format Tanggal');
        $validationDate->setPrompt('Masukkan tanggal dengan format YYYY-MM-DD atau pilih dari kalender.');
        $validationDate->setErrorTitle('Tanggal Tidak Valid');
        $validationDate->setError('Gunakan format tanggal yang benar.');

        for ($i = 2; $i <= 100; $i++) {
            $sheet->getCell("F$i")->setDataValidation(clone $validationDate);
            $sheet->getCell("N$i")->setDataValidation(clone $validationDate);
            
            // Set format cell to Date
            $sheet->getStyle("F$i")->getNumberFormat()->setFormatCode('yyyy-mm-dd');
            $sheet->getStyle("N$i")->getNumberFormat()->setFormatCode('yyyy-mm-dd');
        }

        // Auto size columns
        foreach (range('A', 'N') as $col) {
            $sheet->getColumnDimension($col)->setAutoSize(true);
        }

        $writer = IOFactory::createWriter($spreadsheet, 'Xlsx');
        
        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment;filename="Template_Import_Siswa.xlsx"');
        header('Cache-Control: max-age=0');

        $writer->save('php://output');
        exit;
    }

    public function import(Request $request)
    {
        $request->validate([
            'file' => 'required|mimes:xlsx,xls,csv'
        ]);

        $file = $request->file('file');
        
        try {
            $spreadsheet = IOFactory::load($file->getRealPath());
            $worksheet = $spreadsheet->getActiveSheet();
            $rows = $worksheet->toArray();
            
            array_shift($rows); // Skip header

            $count = 0;
            DB::beginTransaction();

            foreach ($rows as $row) {
                // Mapping:
                // 0:Nama, 1:NIPD, 2:JK, 3:NISN, 4:Tempat Lahir, 
                // 5:Tanggal Lahir, 6:NIK, 7:Agama, 8:Alamat, 9:RT, 10:RW, 
                // 11:Tingkatan, 12:Kelas, 13:Tgl Masuk
                
                if (empty($row[0])) continue;

                $nama_kelas = isset($row[12]) ? trim($row[12]) : null;
                $kelas = null;
                if (!empty($nama_kelas)) {
                    $kelas = Kelas::firstOrCreate(['nama_kelas' => $nama_kelas]);
                }

                // Convert Excel Date format to MySQL format (YYYY-MM-DD)
                $tanggal_lahir = $this->transformDate($row[5]);
                $tgl_masuk = $this->transformDate($row[13]);

                Siswa::updateOrCreate(
                    ['nisn' => $row[3] ?? null],
                    [
                        'nama'          => $row[0],
                        'nipd'          => $row[1] ?? null,
                        'jk'            => (stripos($row[2] ?? '', 'L') === 0) ? 'Laki-laki' : 'Perempuan',
                        'tempat_lahir'  => $row[4] ?? null,
                        'tanggal_lahir' => $tanggal_lahir,
                        'nik'           => $row[6] ?? null,
                        'agama'         => $row[7] ?? null,
                        'alamat'        => $row[8] ?? null,
                        'rt'             => $row[9] ?? null,
                        'rw'             => $row[10] ?? null,
                        'tingkatan'     => $row[11] ?? null,
                        'id_kelas'      => $kelas ? $kelas->id_kelas : null,
                        'tgl_masuk'     => $tgl_masuk,
                    ]
                );
                $count++;
            }

            DB::commit();
            return back()->with('success', "Berhasil mengimpor $count data siswa.");
        } catch (\Exception $e) {
            DB::rollBack();
            return back()->with('error', 'Gagal mengimpor data: ' . $e->getMessage());
        }
    }

    /**
     * Helper to transform Excel date to Y-m-d
     */
    private function transformDate($value)
    {
        if (empty($value)) return null;

        try {
            // If it's a numeric value from Excel (Serial Date)
            if (is_numeric($value)) {
                return \PhpOffice\PhpSpreadsheet\Shared\Date::excelToDateTimeObject($value)->format('Y-m-d');
            }
            
            // If it's a string, try to parse it
            return \Carbon\Carbon::parse($value)->format('Y-m-d');
        } catch (\Exception $e) {
            return null;
        }
    }
}
