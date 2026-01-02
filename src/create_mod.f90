Module create_data_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public :: Create_Data
!
  Type Create_Data
!
     Private
!
     Character(LEN=1024)                            :: HT=char(9)                ! Horizontal tab
!
     Integer(KIND=ikind)                            :: Total_Number_Columns      ! The total number of columns in the .csv file
     Integer(KIND=ikind)                            :: Number_Columns            ! The number of columns to convert to Norbury format
     Integer(KIND=ikind), Allocatable, Dimension(:) :: Columns                   ! The columns to read to convert to Norbury format
     Character(LEN=1024), Allocatable, Dimension(:) :: FILES                     ! The file names of the output files
!
     Integer(KIND=ikind)                            :: LUR                       ! The logical unit  for input
     Integer(KIND=ikind), Allocatable, Dimension(:) :: LUW                       ! The logical units for output
     Real(KIND=rkind)                               :: Energy                    ! Energy value
     Real(KIND=rkind),    Allocatable, Dimension(:) :: Cross_Section             ! The cross section values
     Real(KIND=rkind),    Allocatable, Dimension(:) :: Cross_Section_Error       ! The cross section error values
!
  Contains
     Procedure, Public  :: set_Initialize
     Procedure, Public  :: Read_Input
     Procedure, Private :: Read_Meta
     Procedure, Public  :: Write_Output
     Procedure, Public  :: Finalize
  End Type Create_Data
!
  Interface
!
     Module Subroutine set_Initialize ( CD, PREFIX, INFILE, METFILE )
       Implicit None
       Class ( Create_Data ), Intent(inout) :: CD
       Character(LEN=*),      Intent(in)    :: PREFIX, INFILE, METFILE
     End Subroutine set_Initialize
!
     Module Function Read_Input ( CD ) Result ( EOF )
       Implicit None
       Class ( Create_Data ), Intent(inout) :: CD
       Logical                              :: EOF
     End Function Read_Input
!
     Module Subroutine Read_Meta ( CD, PREFIX, METFILE )
       Implicit None
       Class ( Create_Data ), Intent(inout) :: CD
       Character(LEN=*),      Intent(in)    :: PREFIX, METFILE
     End Subroutine Read_Meta
!
     Module Subroutine Write_Output ( CD )
       Implicit None
       Class ( Create_Data ), Intent(inout) :: CD
     End Subroutine Write_Output
!
     Module Subroutine Finalize ( CD )
       Implicit None
       Class ( Create_Data ), Intent(inout) :: CD
     End Subroutine Finalize
!
  End Interface
!
End Module create_data_mod
