.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CObject__SetCenterOfMass:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CObjectData14ms_aObjectInfoE:byte
extern unk_858c98:byte
extern unk_863c08:byte
public _ZN11CObjectData13SetObjectDataEiR7CObject
public loc_5a2d93
public loc_5a2db8
public loc_5a2de1
public loc_5a2e0d
public loc_5a2e23
public loc_5a2e51
.text segment byte public use32 'CODE'
_ZN11CObjectData13SetObjectDataEiR7CObject:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ax, word ptr [eax + 010h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_5a2e23
mov ecx, dword ptr [esp + 010h]
movsx eax, ax
lea edx, [eax + eax*4]
shl edx, 4
add edx, offset _ZN11CObjectData14ms_aObjectInfoE
mov dword ptr [ecx + 0160h], edx
mov eax, dword ptr [edx]
mov dword ptr [ecx + 08Ch], eax
fld dword ptr [edx + 4]
fstp dword ptr [ecx + 090h]
fld dword ptr [edx + 8]
fstp dword ptr [ecx + 098h]
fld dword ptr [edx + 0Ch]
fstp dword ptr [ecx + 09Ch]
fld dword ptr [edx + 010h]
fstp dword ptr [ecx + 0A0h]
mov al, byte ptr [edx + 01Ch]
mov byte ptr [ecx + 0144h], al
fld dword ptr [edx]
fcomp dword ptr ds:[unk_863c08]
fnstsw ax
test ah, 1
jne short loc_5a2d93
mov eax, dword ptr [ecx + 040h]
and eax, 0FFFFFFFDh
or eax, 0Ch
mov dword ptr [ecx + 040h], eax
mov bl, byte ptr [edx + 01Ch]
test bl, bl
jne short loc_5a2d93
or eax, 0800000h
mov dword ptr [ecx + 040h], eax
loc_5a2d93:
mov dl, byte ptr [edx + 01Dh]
cmp dl, 6
jne short loc_5a2db8
mov edx, dword ptr [ecx + 040h]
mov eax, dword ptr [ecx + 0140h]
or edx, 020h
and eax, 0FFFF3FFFh
pop esi
mov dword ptr [ecx + 040h], edx
mov dword ptr [ecx + 0140h], eax
pop ebx
ret
loc_5a2db8:
cmp dl, 7
jne short loc_5a2de1
mov edx, dword ptr [ecx + 0140h]
mov ebx, dword ptr [ecx + 040h]
or ebx, 02Ch
and edx, 0FFFF7FFFh
or edx, 04000h
pop esi
mov dword ptr [ecx + 040h], ebx
mov dword ptr [ecx + 0140h], edx
pop ebx
ret
loc_5a2de1:
cmp dl, 8
jne short loc_5a2e0d
or dword ptr [ecx + 040h], 040h
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 014h]
fld dword ptr [edx + 8]
push ecx
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp]
push 0
push 0
call near ptr CObject__SetCenterOfMass
pop esi
pop ebx
ret
loc_5a2e0d:
cmp dl, 9
jne short loc_5a2e51
mov eax, dword ptr [ecx + 040h]
and eax, 0FFFFFFFDh
or eax, 080h
pop esi
mov dword ptr [ecx + 040h], eax
pop ebx
ret
loc_5a2e23:
mov eax, dword ptr [esp + 010h]
mov ecx, 047C34F80h
mov dword ptr [eax + 08Ch], ecx
mov dword ptr [eax + 090h], ecx
mov ecx, dword ptr [eax + 040h]
and ecx, 0FFFFFFFDh
or ecx, 080000Ch
mov dword ptr [eax + 0160h], offset _ZN11CObjectData14ms_aObjectInfoE
mov dword ptr [eax + 040h], ecx
loc_5a2e51:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
