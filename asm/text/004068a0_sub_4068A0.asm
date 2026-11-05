.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CloseHandle@4:byte
extern __imp__SetLastError@4:byte
extern _streamHandles:byte
extern _streamNames:byte
public _sub_4068A0
public loc_4068b7
.text segment byte public use32 'CODE'
_sub_4068A0:
push esi
mov esi, dword ptr [esp + 8]
sar esi, 018h
mov eax, dword ptr [esi*4 + _streamHandles]
test eax, eax
jne short loc_4068b7
xor al, al
pop esi
ret
loc_4068b7:
push 0
call dword ptr ds:[__imp__SetLastError@4]
mov eax, dword ptr [esi*4 + _streamHandles]
push eax
call dword ptr ds:[__imp__CloseHandle@4]
mov dword ptr [esi*4 + _streamHandles], 0
shl esi, 6
mov byte ptr [esi + _streamNames], 0
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
