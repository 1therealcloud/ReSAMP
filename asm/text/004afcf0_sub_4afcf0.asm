.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_4afcf0:near
extern _vmt_CEvent_85B2E0:byte
public sub_4afcf0
public loc_4afdad
public loc_4afdb9
.text segment byte public use32 'CODE'
sub_4afcf0:
push -1
push offset _eh_handler_4afcf0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
xor ebx, ebx
push edi
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esi + 4], ebx
mov byte ptr [esi + 8], bl
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi], offset _vmt_CEvent_85B2E0
mov edx, dword ptr [ecx]
lea eax, [esi + 0Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax]
lea edx, [esi + 018h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 030h]
mov dword ptr [esi + 02Ch], eax
mov al, byte ptr [esp + 048h]
mov dword ptr [esi + 024h], ecx
mov ecx, dword ptr [esp + 040h]
and al, 1
mov dword ptr [esi + 028h], edx
mov dl, byte ptr [esp + 038h]
lea edi, [esi + 030h]
mov dword ptr [edi], ecx
mov cl, byte ptr [esi + 035h]
shl al, 1
mov byte ptr [esi + 034h], dl
mov dl, byte ptr [esp + 044h]
and cl, 0FCh
or al, cl
mov ecx, dword ptr [esp + 020h]
and dl, 1
or al, dl
cmp ecx, ebx
mov byte ptr [esi + 035h], al
mov al, byte ptr [esp + 034h]
mov byte ptr [esi + 036h], al
lea eax, [esi + 038h]
mov dword ptr [esp + 018h], ebx
mov byte ptr [esi + 037h], bl
mov dword ptr [eax], ecx
je short loc_4afdad
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4afdad:
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_4afdb9
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4afdb9:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 02Ch
db 090h
.text ends
end
