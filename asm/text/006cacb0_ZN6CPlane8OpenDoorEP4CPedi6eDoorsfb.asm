.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile8OpenDoorEP4CPedi6eDoorsfb:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6cacb0:near
extern unk_c1cafc:byte
public _ZN6CPlane8OpenDoorEP4CPedi6eDoorsfb
public loc_6cad74
.text segment byte public use32 'CODE'
_ZN6CPlane8OpenDoorEP4CPedi6eDoorsfb:
mov eax, dword ptr fs:[0]
mov edx, dword ptr [esp + 4]
push -1
push offset _eh_handler_6cacb0
push eax
mov eax, dword ptr [esp + 020h]
mov dword ptr fs:[0], esp
sub esp, 054h
push ebx
mov ebx, dword ptr [esp + 06Ch]
push esi
push edi
mov edi, dword ptr [esp + 078h]
push eax
mov esi, ecx
mov ecx, dword ptr [esp + 080h]
push ecx
push edi
push ebx
push edx
mov ecx, esi
call near ptr _ZN11CAutomobile8OpenDoorEP4CPedi6eDoorsfb
cmp word ptr [esi + 022h], 0201h
jne short loc_6cad74
mov al, byte ptr ds:[unk_c1cafc]
test al, al
je short loc_6cad74
mov eax, dword ptr [esi + ebx*4 + 0648h]
push 0
add eax, 010h
push eax
lea ecx, [esp + 020h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov edx, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 048h]
lea eax, [edi + edi*2]
fld dword ptr [esi + eax*8 + 05C4h]
lea eax, [esi + eax*8]
fsub dword ptr [eax + 05C8h]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esp + 050h]
push edx
fadd dword ptr [esp + 050h]
mov dword ptr [esp + 06Ch], 0
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
push edx
push ecx
lea ecx, [esp + 024h]
call near ptr _ZN7CMatrix12SetTranslateEfff
lea ecx, [esp + 018h]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 018h]
mov dword ptr [esp + 068h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6cad74:
mov ecx, dword ptr [esp + 060h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 060h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
