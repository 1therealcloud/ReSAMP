.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
extern _Znaj:near
extern __imp__GetDriveTypeA@4:byte
extern __imp__GetLogicalDriveStringsA@8:byte
extern __imp__GetVolumeInformationA@32:byte
extern __imp__SetErrorMode@4:byte
extern __imp__lstrcpyA@8:byte
extern __imp__lstrlenA@4:byte
extern aGta_san_andrea:byte
public _getDvdGamePath
public loc_747340
public loc_74739a
public loc_74739c
public loc_7473a1
public loc_7473a5
public loc_7473bb
.text segment byte public use32 'CODE'
_getDvdGamePath:
sub esp, 0110h
push ebx
push ebp
push esi
push edi
xor edi, edi
push 1
mov dword ptr [esp + 01Ch], edi
call dword ptr ds:[__imp__SetErrorMode@4]
mov ebx, dword ptr ds:[__imp__GetLogicalDriveStringsA@8]
push edi
push edi
call ebx
mov esi, eax
push esi
call near ptr _Znaj
add esp, 4
mov ebp, eax
push ebp
push esi
call ebx
mov esi, eax
xor ebx, ebx
test esi, esi
mov dword ptr [esp + 01Ch], esi
jbe short loc_7473a1
nop
loc_747340:
mov al, byte ptr [ebx + ebp*1]
mov byte ptr [esp + edi*1 + 010h], al
mov al, byte ptr [ebx + ebp*1]
inc edi
test al, al
jne short loc_74739c
lea ecx, [esp + 010h]
push ecx
call dword ptr ds:[__imp__GetDriveTypeA@4]
cmp eax, 5
jne short loc_74739a
push 0
push 0
push 0
push 0
push 0
push 0FFh
lea edx, [esp + 038h]
push edx
lea eax, [esp + 02Ch]
push eax
call dword ptr ds:[__imp__GetVolumeInformationA@32]
test eax, eax
je short loc_74739a
mov edi, offset aGta_san_andrea
lea esi, [esp + 020h]
mov ecx, 010h
xor edx, edx
repe cmpsb
je short loc_7473bb
mov esi, dword ptr [esp + 01Ch]
loc_74739a:
xor edi, edi
loc_74739c:
inc ebx
cmp ebx, esi
jb short loc_747340
loc_7473a1:
mov esi, dword ptr [esp + 018h]
loc_7473a5:
push ebp
call near ptr _ZdaPv
add esp, 4
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 0110h
ret
loc_7473bb:
lea eax, [esp + 010h]
push eax
call dword ptr ds:[__imp__lstrlenA@4]
add eax, 021h
push eax
call near ptr _Znaj
add esp, 4
lea ecx, [esp + 010h]
mov esi, eax
push ecx
push esi
call dword ptr ds:[__imp__lstrcpyA@8]
jmp short loc_7473a5
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
