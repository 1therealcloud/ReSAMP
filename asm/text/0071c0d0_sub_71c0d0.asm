.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _rand:near
extern sub_71bc40:near
public sub_71c0d0
public loc_71c115
public loc_71c133
public loc_71c195
.text segment byte public use32 'CODE'
sub_71c0d0:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
jne near ptr loc_71c195
movsx ecx, word ptr [esi + 022h]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
test eax, eax
je near ptr loc_71c195
mov ax, word ptr [eax + 012h]
and ax, 07800h
cmp ax, 02000h
je short loc_71c115
cmp ax, 02800h
jne near ptr loc_71c195
loc_71c115:
test byte ptr [esi + 01Ch], 1
je short loc_71c195
mov eax, dword ptr [esi + 0140h]
test al, 010h
jne short loc_71c133
or eax, 010h
mov dword ptr [esi + 0140h], eax
pop esi
add esp, 0Ch
ret
loc_71c133:
call near ptr _rand
and al, 3
cmp al, 2
jne short loc_71c195
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
push 0
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
sub esp, 0Ch
mov edx, esp
mov dword ptr [esp + 020h], 0
mov eax, dword ptr [esp + 020h]
mov dword ptr [edx], eax
mov dword ptr [esp + 024h], 0
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 028h], 0
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
push 0
push esi
mov dword ptr [edx + 8], eax
call near ptr sub_71bc40
add esp, 024h
loc_71c195:
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
