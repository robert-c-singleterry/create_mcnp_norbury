Program create
!
  Use command_line_argument_data_mod
  Use create_data_mod
!
  Implicit None
!
  Character(LEN=1024)                 :: PREFIX, CSV_FILE, META_FILE
  Logical                             :: Error, End_File
  Type ( Command_Line_Argument_Data ) :: CLA
  Type ( Create_Data )                :: CD
!
! Get the prefix
!
  Error = CLA%Command_Line_Argument ( 1, PREFIX )
  If ( Error ) Then
     Write ( *, '(a)' ) '% create <output prefix> <input csv file name> <meta-data file>'
     Error Stop "create Abort"
  Else
     Write (*,'(2a)') 'Reading Prefix   : ', trim(PREFIX)
  End If
!
! Get CSV file name
!
  Error = CLA%Command_Line_Argument ( 2, CSV_FILE )
  If ( Error ) Then
     Write ( *, '(a)' ) '% create <output prefix> <input csv file name> <meta-data file>'
     Error Stop "create Abort"
  Else
     Write (*,'(2a)') 'Reading CSV  File: ', trim(CSV_FILE)
  End If
!
! Get Meta-data file name
!
  Error = CLA%Command_Line_Argument ( 3, META_FILE )
  If ( Error ) Then
     Write ( *, '(a)' ) '% create <output prefix> <input csv file name> <meta-data file>'
     Error Stop "create Abort"
  Else
     Write (*,'(2a)') 'Reading META File: ', trim(META_FILE)
  End If
!
! Initalize the data
!
  Call CD%set_Initialize ( PREFIX, CSV_FILE, META_FILE )
!
! Read all the lines in the CSV file and write the output
!
  Do
     End_File = CD%Read_Input()
     If ( End_File ) Exit
     Call CD%Write_Output()
  End Do
!
! Finalize the out files
!
  Call CD%Finalize()
!
  Write ( *, '(a)' ) 'Conversion finished'
!
End Program create
