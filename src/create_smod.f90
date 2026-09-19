Submodule ( create_data_mod ) create_data_smod
!
  Implicit None
!
Contains
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Read_Meta
!
     Integer          :: LU, i
     Character(LEN=8) :: file
!
     Open ( newunit=LU, file=METFILE, status='old' )
!
     Read ( unit=LU, fmt=* )             CD%Total_Number_Columns
     Allocate ( CD%Cross_Section       ( CD%Total_Number_Columns ), source=0.0_rkind )
     Allocate ( CD%Cross_Section_Error ( CD%Total_Number_Columns ), source=0.0_rkind )
!
     Read ( unit=LU, fmt=* )             CD%Number_Columns
     Allocate ( CD%LUW                 ( CD%Number_Columns       ), source=0_ikind   )
     Allocate ( CD%Columns             ( CD%Number_Columns       ), source=0_ikind   )
     Allocate ( CD%FILES               ( CD%Number_Columns       )                   )
!
     Do i = 1, CD%Number_Columns
        Read ( unit=LU, fmt=* ) file, CD%Columns(i)
        CD%FILES(i) = trim(PREFIX) // '_' // trim(file) // '.txt'
     End Do
!
     Close ( unit=LU )
!
  End Procedure Read_Meta
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure set_Initialize
!
     Integer(KIND=ikind)  :: i
!
     Call CD%Read_Meta ( PREFIX, METFILE )
!
     Open ( newunit=CD%LUR, file=INFILE, status='old' )
!
     Read ( unit=CD%LUR, fmt=* )
!
     Do i = 1, CD%Number_Columns
        Open ( newunit=CD%LUW(i), file=CD%FILES(i), status='replace' )
     End Do
!
  End Procedure set_Initialize
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Read_Input
     Integer(KIND=ikind) :: j
     Real(KIND=rkind)    :: rdum
     Read ( unit=CD%LUR, fmt=*, end=1 ) rdum, CD%Energy, ( CD%Cross_Section(j), CD%Cross_Section_Error(j), j = 1, CD%Total_Number_Columns )
     EOF = .false.
     Return
1    Continue
     EOF = .true.
  End Procedure Read_Input
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Write_Output
     Integer(KIND=ikind) :: i
     Do i = 1, CD%Number_Columns
        Associate ( C => CD%Columns(i) )
          Associate ( X => CD%Cross_Section(C), E => CD%Cross_Section_Error(C) )
            If ( X .gt. 0.0 ) Then
               If ( abs(X-E)/X .gt. 1e-4 ) Then
                  Write ( unit=CD%LUW(i), fmt='(:,6(1pe14.7,a1))' ) CD%Energy, CD%HT, X, CD%HT, 0.0, CD%HT, 0.0, CD%HT, E, CD%HT, E
               End If
            End If
          End Associate
        End Associate
     End Do
  End Procedure Write_Output
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
  Module Procedure Finalize
     Integer(KIND=ikind) :: i
     Do i = 1, CD%Number_Columns
        Close ( unit=CD%LUW(i) )
     End Do
     Close ( unit=CD%LUR )
  End Procedure Finalize
!
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!
End Submodule create_data_smod
