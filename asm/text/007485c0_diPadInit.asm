.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern _ZN24CControllerConfigManager30InitDefaultControlConfigJoyPadEj:near
extern _initPads:near
extern unk_c17054:byte
extern unk_c92148:byte
extern unk_c9214c:byte
extern unk_c92150:byte
extern unk_c92158:byte
extern unk_c9215c:byte
extern unk_c92160:byte
extern unk_c92168:byte
public _diPadInit
public loc_7485d0
public loc_748664
public loc_748695
.text segment byte public use32 'CODE'
_diPadInit:
sub esp, 040h
push ebx
mov eax, offset unk_c92148
xor ebx, ebx
jmp short loc_7485d0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7485d0:
mov dword ptr [eax - 4], ebx
mov byte ptr [eax], bl
mov byte ptr [eax + 1], bl
mov byte ptr [eax + 2], bl
add eax, 010h
cmp eax, offset unk_c92168
jl short loc_7485d0
call near ptr _initPads
mov eax, dword ptr ds:[unk_c17054]
cmp dword ptr [eax + 020h], ebx
je short loc_748664
mov byte ptr ds:[unk_c92148], 1
mov dword ptr [esp + 018h], 02Ch
mov eax, dword ptr [eax + 020h]
mov ecx, dword ptr [eax]
lea edx, [esp + 018h]
push edx
push eax
call dword ptr [ecx + 0Ch]
mov eax, dword ptr ds:[unk_c17054]
lea edx, [esp + 4]
push edx
mov dword ptr [esp + 8], 014h
mov dword ptr [esp + 0Ch], 010h
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov eax, dword ptr [eax + 020h]
mov ecx, dword ptr [eax]
push 018h
push eax
call dword ptr [ecx + 014h]
mov eax, dword ptr [esp + 014h]
movzx ecx, ax
mov dword ptr ds:[unk_c9214c], ecx
shr eax, 010h
push 020h
mov ecx, offset ControlsManager
mov dword ptr ds:[unk_c92150], eax
call near ptr _ZN24CControllerConfigManager30InitDefaultControlConfigJoyPadEj
mov eax, dword ptr ds:[unk_c17054]
loc_748664:
mov eax, dword ptr [eax + 024h]
cmp eax, ebx
pop ebx
je short loc_748695
mov edx, dword ptr [eax]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
push 018h
push eax
call dword ptr [edx + 014h]
mov eax, dword ptr [esp + 010h]
movzx edx, ax
shr eax, 010h
mov dword ptr ds:[unk_c9215c], edx
mov dword ptr ds:[unk_c92160], eax
mov byte ptr ds:[unk_c92158], 1
loc_748695:
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
