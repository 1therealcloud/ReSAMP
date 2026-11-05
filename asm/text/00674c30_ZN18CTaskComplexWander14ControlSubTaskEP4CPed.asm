.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi:near
extern _ZN4CPed3SayEtjfhhh:near
extern sub_645700:near
extern sub_669f60:near
extern sub_674560:near
extern unk_86c938:byte
extern unk_86fc78:byte
public _ZN18CTaskComplexWander14ControlSubTaskEP4CPed
public loc_674c9f
public loc_674ced
public loc_674d01
public loc_674d35
public loc_674d69
public loc_674d74
.text segment byte public use32 'CODE'
_ZN18CTaskComplexWander14ControlSubTaskEP4CPed:
sub esp, 0Ch
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02C0h
je near ptr loc_674d74
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02CFh
je near ptr loc_674d74
test byte ptr [esi + 024h], 2
mov ebp, dword ptr [esi + 8]
je short loc_674c9f
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 010h]
cmp eax, 0384h
jne short loc_674c9f
mov dl, byte ptr [esi + 024h]
mov eax, 0FFFFh
and dl, 0FDh
mov word ptr [esi + 01Ch], ax
mov word ptr [esi + 018h], ax
mov eax, dword ptr [esp + 018h]
mov byte ptr [esi + 024h], dl
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_674c9f:
test byte ptr [esi + 024h], 4
push edi
je short loc_674ced
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0384h
jne short loc_674ced
mov al, byte ptr [esi + 024h]
mov edi, dword ptr [esp + 01Ch]
and al, 0FBh
mov byte ptr [esi + 024h], al
lea eax, [esi + 01Ch]
push eax
lea ecx, [esp + 010h]
push ecx
push edi
mov ecx, esi
call near ptr sub_669f60
mov edx, dword ptr ds:[unk_86fc78]
mov ecx, dword ptr [esi + 8]
push 0
push edx
lea eax, [esp + 014h]
push eax
call near ptr sub_645700
mov ebp, dword ptr [esi + 8]
jmp short loc_674d01
loc_674ced:
mov edi, dword ptr [esp + 01Ch]
push edi
mov ecx, esi
call near ptr sub_674560
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 030h]
loc_674d01:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0384h
jne short loc_674d35
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [ecx + 8], edx
cmp dword ptr [esi + 0Ch], 4
jg short loc_674d35
push 0
push 0
push 0
push 03DCCCCCDh
push 0
push 02Dh
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_674d35:
mov eax, dword ptr [edi + 047Ch]
mov ecx, dword ptr [eax + 0274h]
cmp ecx, dword ptr ds:[unk_86c938]
jle short loc_674d69
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_674d69
push 01A5h
push edi
mov ecx, esi
call near ptr _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi
mov ebp, eax
loc_674d69:
pop edi
pop esi
mov eax, ebp
pop ebp
add esp, 0Ch
ret 4
loc_674d74:
mov eax, dword ptr [esi + 8]
pop esi
pop ebp
add esp, 0Ch
ret 4
db 090h
.text ends
end
