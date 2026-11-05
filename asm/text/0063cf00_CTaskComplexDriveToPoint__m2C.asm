.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern fZero:byte
public CTaskComplexDriveToPoint__m2C
public loc_63cf44
.text segment byte public use32 'CODE'
CTaskComplexDriveToPoint__m2C:
push esi
mov esi, ecx
fld dword ptr [esi + 010h]
push edi
mov edi, dword ptr [esi + 0Ch]
fcomp dword ptr ds:[fZero]
mov al, byte ptr [edi + 03B9h]
mov byte ptr [esi + 01Dh], al
mov cl, byte ptr [edi + 03BAh]
fnstsw ax
mov byte ptr [esi + 01Eh], cl
mov dl, byte ptr [edi + 03D0h]
test ah, 041h
mov byte ptr [esi + 01Fh], dl
mov byte ptr [esi + 020h], 1
jne short loc_63cf44
fld dword ptr [esi + 010h]
call near ptr __ftol2
mov byte ptr [edi + 03D0h], al
loc_63cf44:
mov eax, dword ptr [esi + 0Ch]
mov cl, byte ptr [esi + 018h]
mov byte ptr [eax + 03B9h], cl
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
pop edi
mov dword ptr [edx + 03ACh], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
