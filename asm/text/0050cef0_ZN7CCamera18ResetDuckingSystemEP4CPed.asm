.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern fOne:byte
extern unk_858b8c:byte
extern unk_8630ec:byte
extern unk_8ccb94:byte
extern unk_8ccb98:byte
public _ZN7CCamera18ResetDuckingSystemEP4CPed
public loc_50cf72
public loc_50cf7e
public loc_50cf96
.text segment byte public use32 'CODE'
_ZN7CCamera18ResetDuckingSystemEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
push edi
mov edi, ecx
mov dword ptr [edi + 0C54h], 0
mov dword ptr [edi + 0C58h], 0
je near ptr loc_50cf96
mov ecx, dword ptr [esi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_50cf96
test dword ptr [esi + 046Ch], 04000000h
je short loc_50cf96
mov cl, byte ptr [eax + 019h]
test cl, cl
jne short loc_50cf96
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[unk_8630ec]
fnstsw ax
test ah, 041h
jne short loc_50cf72
fld dword ptr ds:[unk_8ccb98]
fsub dword ptr ds:[unk_858b8c]
jmp short loc_50cf7e
loc_50cf72:
fld dword ptr ds:[unk_8ccb94]
fsub dword ptr ds:[fOne]
loc_50cf7e:
fstp dword ptr [edi + 0C54h]
mov dword ptr [edi + 0C58h], 0BEB33333h
fcomp dword ptr ds:[unk_8630ec]
fnstsw ax
loc_50cf96:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
