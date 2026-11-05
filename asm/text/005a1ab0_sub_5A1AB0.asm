.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRopes6aRopesE:byte
extern _ZN6CRopes8FindRopeEj:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _sub_556760:near
extern sub_556030:near
extern unk_b76bcc:byte
extern unk_b76bd0:byte
public _sub_5A1AB0
public loc_5a1b3e
public loc_5a1b47
.text segment byte public use32 'CODE'
_sub_5A1AB0:
sub esp, 018h
push ebx
push esi
push edi
push ecx
call near ptr _ZN6CRopes8FindRopeEj
mov esi, eax
imul esi, esi, 0328h
add esp, 4
lea ecx, [esi + _ZN6CRopes6aRopesE]
call near ptr sub_556030
mov ebx, dword ptr [esp + 028h]
lea edi, [esi + unk_b76bd0]
push edi
mov ecx, ebx
mov dword ptr [edi], ebx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push ebx
call near ptr _sub_556760
fstp dword ptr [esp + 018h]
mov eax, dword ptr [edi]
lea ecx, [esp + 010h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [eax + 014h]
push ecx
push eax
lea edx, [esp + 024h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
mov ecx, dword ptr [esi + unk_b76bcc]
fld dword ptr [eax]
mov eax, dword ptr [ecx + 014h]
add esp, 010h
test eax, eax
je short loc_5a1b3e
fstp dword ptr [eax + 030h]
mov eax, dword ptr [ecx + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [ecx + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_5a1b47
loc_5a1b3e:
fstp dword ptr [ecx + 4]
fstp dword ptr [ecx + 8]
fstp dword ptr [ecx + 0Ch]
loc_5a1b47:
mov esi, dword ptr [esi + unk_b76bcc]
mov eax, dword ptr [esi + 01Ch]
and eax, 0FFFFFFFEh
pop edi
mov dword ptr [esi + 01Ch], eax
pop esi
pop ebx
add esp, 018h
ret 4
db 090h
.text ends
end
