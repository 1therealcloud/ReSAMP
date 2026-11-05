.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern fOne:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_8630ec:byte
extern unk_8ccb94:byte
extern unk_8ccb98:byte
public sub_50cfa0
public loc_50d01b
public loc_50d029
public loc_50d02d
public loc_50d057
public loc_50d059
public loc_50d06d
public loc_50d081
.text segment byte public use32 'CODE'
sub_50cfa0:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov ecx, dword ptr [esi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov ecx, dword ptr [esi + 047Ch]
push 1
mov dword ptr [esp + 010h], 0
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_50d029
test dword ptr [esi + 046Ch], 04000000h
je short loc_50d029
mov cl, byte ptr [eax + 019h]
test cl, cl
jne short loc_50d029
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
fcomp dword ptr ds:[unk_8630ec]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_50d01b
fld dword ptr ds:[unk_8ccb98]
fsub dword ptr ds:[unk_858b8c]
jmp short loc_50d02d
loc_50d01b:
fld dword ptr ds:[unk_8ccb94]
fsub dword ptr ds:[fOne]
jmp short loc_50d02d
loc_50d029:
fld dword ptr [esp + 0Ch]
loc_50d02d:
mov al, byte ptr [esp + 018h]
test al, al
jne short loc_50d057
fsub dword ptr [edi + 0C54h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b1c]
fmulp st(1), st(0)
fadd dword ptr [edi + 0C54h]
fstp dword ptr [edi + 0C54h]
jmp short loc_50d059
loc_50d057:
fstp st(0)
loc_50d059:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_50d06d
fld dword ptr [edi + 0C54h]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
loc_50d06d:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_50d081
fld dword ptr [edi + 0C54h]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
loc_50d081:
pop edi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
