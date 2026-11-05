.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _printf:near
extern aTooManyObjects:byte
extern mode:byte
public _ZN10CDirectory11ReadDirFileEPKc
public loc_5323a0
public loc_5323d6
public loc_5323e3
public loc_5323ed
.text segment byte public use32 'CODE'
_ZN10CDirectory11ReadDirFileEPKc:
sub esp, 028h
mov eax, dword ptr [esp + 02Ch]
push ebx
push ebp
push offset mode
push eax
mov ebp, ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push 4
lea ecx, [esp + 014h]
mov ebx, eax
push ecx
push ebx
mov byte ptr [esp + 01Ch], 0
mov dword ptr [esp + 01Dh], 0
call near ptr _ZN8CFileMgr4ReadEiPci
push 4
lea edx, [esp + 04Ch]
push edx
push ebx
call near ptr _ZN8CFileMgr4ReadEiPci
mov eax, dword ptr [esp + 054h]
add esp, 020h
test eax, eax
je short loc_5323ed
push esi
push edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5323a0:
dec dword ptr [esp + 03Ch]
push 020h
lea eax, [esp + 01Ch]
push eax
push ebx
call near ptr _ZN8CFileMgr4ReadEiPci
mov edi, dword ptr [ebp + 8]
mov eax, dword ptr [ebp + 4]
add esp, 0Ch
cmp edi, eax
jge short loc_5323d6
mov ecx, dword ptr [ebp]
shl edi, 5
add edi, ecx
mov ecx, 8
lea esi, [esp + 018h]
rep movsd
inc dword ptr [ebp + 8]
jmp short loc_5323e3
loc_5323d6:
push offset aTooManyObjects
call near ptr _printf
add esp, 4
loc_5323e3:
mov eax, dword ptr [esp + 03Ch]
test eax, eax
jne short loc_5323a0
pop edi
pop esi
loc_5323ed:
mov edx, dword ptr [esp + 034h]
dec edx
push ebx
mov dword ptr [esp + 038h], edx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop ebp
pop ebx
add esp, 028h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
