.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern unk_c9a6b4:byte
extern unk_c9a6b8:byte
public _StalacTiteAlloc
public loc_8058e0
.text segment byte public use32 'CODE'
_StalacTiteAlloc:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr ds:[unk_c9a6b8]
sub esp, 8
lea ecx, [eax + 3]
mov eax, dword ptr ds:[unk_c9a6b4]
and ecx, 0FFFFFFFCh
sub eax, ecx
cmp eax, edx
mov dword ptr ds:[unk_c9a6b4], eax
jae short loc_8058e0
add eax, ecx
push ecx
push 080000013h
mov dword ptr ds:[unk_c9a6b4], eax
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 8]
mov dword ptr [esp + 0Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
loc_8058e0:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
