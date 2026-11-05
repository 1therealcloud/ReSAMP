.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_61ac50:near
public _ZN23CTaskSimpleRunTimedAnim10ProcessPedEP4CPed
public loc_61bbef
public loc_61bc0e
public loc_61bc31
public loc_61bc67
.text segment byte public use32 'CODE'
_ZN23CTaskSimpleRunTimedAnim10ProcessPedEP4CPed:
push esi
mov esi, ecx
test byte ptr [esi + 0Ch], 1
je short loc_61bbef
mov al, 1
pop esi
ret 4
loc_61bbef:
mov al, byte ptr [esi + 02Ch]
test al, al
push edi
mov edi, dword ptr [esp + 0Ch]
je short loc_61bc31
mov al, byte ptr [esi + 02Dh]
test al, al
je short loc_61bc0e
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 024h], eax
mov byte ptr [esi + 02Dh], 0
loc_61bc0e:
mov ecx, dword ptr [esi + 028h]
mov edx, dword ptr [esi + 024h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, edx
cmp eax, ecx
sbb al, al
inc al
test al, al
je short loc_61bc31
mov edx, dword ptr [esi]
push 0
push 0
push edi
mov ecx, esi
call dword ptr [edx + 018h]
loc_61bc31:
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_61bc67
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [edi + 018h]
push eax
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_61bc67
mov eax, dword ptr [esi + 020h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push edi
mov ecx, esi
mov dword ptr [esi + 024h], edx
mov dword ptr [esi + 028h], eax
mov byte ptr [esi + 02Ch], 1
call near ptr sub_61ac50
loc_61bc67:
mov al, byte ptr [esi + 0Ch]
pop edi
and al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
