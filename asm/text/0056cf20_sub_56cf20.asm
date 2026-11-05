.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern _eh_handler_56cf20:near
extern sub_56ce30:near
extern unk_b9b7d0:byte
public sub_56cf20
public loc_56cf77
public loc_56cf7e
.text segment byte public use32 'CODE'
sub_56cf20:
push -1
push offset _eh_handler_56cf20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr ds:[unk_b9b7d0]
test eax, eax
jne short loc_56cf7e
push 080h
call near ptr _Znwj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_56cf77
mov ecx, eax
call near ptr sub_56ce30
mov dword ptr ds:[unk_b9b7d0], eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_56cf77:
xor eax, eax
mov dword ptr ds:[unk_b9b7d0], eax
loc_56cf7e:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
