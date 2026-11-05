.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MaxNumberOfCarsInUse:byte
extern MaxNumberOfPedsInUse:byte
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr8ReadLineEiPci:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aF:byte
extern aGta3_ini:byte
extern aR:byte
extern gString:byte
extern gta3ini_flt1:byte
extern gta3ini_flt2:byte
extern gta_empty_string:byte
extern sscanf:near
extern unk_858b3c:byte
extern unk_858b8c:byte
public _ZN8CIniFile11LoadIniFileEv
public loc_56d0dd
public loc_56d0fa
public loc_56d140
public loc_56d15d
public loc_56d166
.text segment byte public use32 'CODE'
_ZN8CIniFile11LoadIniFileEv:
push esi
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset aR
push offset aGta3_ini
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
add esp, 0Ch
test esi, esi
je near ptr loc_56d166
push 0C8h
push offset gString
push esi
call near ptr _ZN8CFileMgr8ReadLineEiPci
push offset gta3ini_flt1
push offset aF
push offset gString
call near ptr sscanf
fld dword ptr ds:[unk_858b8c]
fcomp dword ptr ds:[gta3ini_flt1]
add esp, 018h
fnstsw ax
test ah, 041h
jne short loc_56d0dd
mov dword ptr ds:[gta3ini_flt1], 03F000000h
jmp short loc_56d0fa
loc_56d0dd:
fld dword ptr ds:[unk_858b3c]
fcomp dword ptr ds:[gta3ini_flt1]
fnstsw ax
test ah, 5
jp short loc_56d0fa
mov dword ptr ds:[gta3ini_flt1], 040400000h
loc_56d0fa:
push 0C8h
push offset gString
push esi
call near ptr _ZN8CFileMgr8ReadLineEiPci
push offset gta3ini_flt2
push offset aF
push offset gString
call near ptr sscanf
fld dword ptr ds:[unk_858b8c]
fcomp dword ptr ds:[gta3ini_flt2]
add esp, 018h
fnstsw ax
test ah, 041h
jne short loc_56d140
mov dword ptr ds:[gta3ini_flt2], 03F000000h
jmp short loc_56d15d
loc_56d140:
fld dword ptr ds:[unk_858b3c]
fcomp dword ptr ds:[gta3ini_flt2]
fnstsw ax
test ah, 5
jp short loc_56d15d
mov dword ptr ds:[gta3ini_flt2], 040400000h
loc_56d15d:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
loc_56d166:
mov dword ptr ds:[MaxNumberOfPedsInUse], 019h
mov dword ptr ds:[MaxNumberOfCarsInUse], 0Ch
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
