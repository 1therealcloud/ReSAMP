.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _ZN4CPed21m_sGunFlashBlendStartE:byte
extern _rand:near
extern unk_858c7c:byte
extern unk_859e2c:byte
extern unk_86c2f8:byte
extern unk_8d232c:byte
public _ZN4CPed10DoGunFlashEib
public loc_5df389
public loc_5df3aa
public loc_5df3ec
.text segment byte public use32 'CODE'
_ZN4CPed10DoGunFlashEib:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 04F4h]
test eax, eax
je near ptr loc_5df3ec
mov eax, dword ptr [esi + 04F8h]
test eax, eax
je near ptr loc_5df3ec
mov al, byte ptr [esp + 0Ch]
test al, al
je short loc_5df389
mov ax, word ptr ds:[_ZN4CPed21m_sGunFlashBlendStartE]
mov word ptr [esi + 0508h], ax
movzx eax, word ptr ds:[_ZN4CPed21m_sGunFlashBlendStartE]
cdq
idiv dword ptr [esp + 8]
mov word ptr [esi + 050Ah], ax
jmp short loc_5df3aa
loc_5df389:
mov cx, word ptr ds:[_ZN4CPed21m_sGunFlashBlendStartE]
mov word ptr [esi + 0504h], cx
movzx eax, word ptr ds:[_ZN4CPed21m_sGunFlashBlendStartE]
cdq
idiv dword ptr [esp + 8]
mov word ptr [esi + 0506h], ax
loc_5df3aa:
call near ptr _rand
mov edx, dword ptr [esi + 04F8h]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
push 1
push ecx
add edx, 010h
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_86c2f8]
fsub dword ptr ds:[unk_859e2c]
fstp dword ptr [esp]
push offset unk_8d232c
push edx
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
add esp, 010h
mov al, 1
pop esi
ret 8
loc_5df3ec:
xor al, al
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
