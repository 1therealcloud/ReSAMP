.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern unk_859020:byte
extern unk_8630ec:byte
extern unk_8630f0:byte
public sub_50d090
public loc_50d100
public loc_50d104
public loc_50d12e
public loc_50d130
public loc_50d144
public loc_50d158
.text segment byte public use32 'CODE'
sub_50d090:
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
je short loc_50d100
test dword ptr [esi + 046Ch], 04000000h
je short loc_50d100
mov cl, byte ptr [eax + 019h]
test cl, cl
jne short loc_50d100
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
fstp st(0)
fstp st(0)
fld dword ptr ds:[unk_8630f0]
fnstsw ax
jmp short loc_50d104
loc_50d100:
fld dword ptr [esp + 0Ch]
loc_50d104:
mov al, byte ptr [esp + 018h]
test al, al
jne short loc_50d12e
fsub dword ptr [edi + 0C58h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_859020]
fmulp st(1), st(0)
fadd dword ptr [edi + 0C58h]
fstp dword ptr [edi + 0C58h]
jmp short loc_50d130
loc_50d12e:
fstp st(0)
loc_50d130:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_50d144
fld dword ptr [edi + 0C58h]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
loc_50d144:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_50d158
fld dword ptr [edi + 0C58h]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
loc_50d158:
pop edi
pop esi
ret 010h
db 090h,090h,090h
.text ends
end
