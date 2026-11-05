.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c58:byte
extern unk_858f8c:byte
extern unk_859030:byte
extern unk_859524:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN7CCamera13GetScreenRectER5CRect
public loc_50abdd
.text segment byte public use32 'CODE'
_ZN7CCamera13GetScreenRectER5CRect:
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr [esi], 0
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esi + 8]
mov al, byte ptr [ecx + 03Dh]
test al, al
je short loc_50abdd
mov eax, dword ptr ds:[unk_c17048]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr [ecx + 0144h]
fmul dword ptr ds:[unk_858c58]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858f8c]
fsubp st(1), st(0)
fstp dword ptr [esi + 4]
mov eax, dword ptr ds:[unk_c17048]
fild dword ptr ds:[unk_c17048]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr [ecx + 0144h]
fmul dword ptr ds:[unk_858c58]
fsubr st(0), st(1)
fxch st(1)
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_859030]
fsubp st(1), st(0)
fstp dword ptr [esi + 0Ch]
pop esi
ret 4
loc_50abdd:
mov dword ptr [esi + 4], 0
fild dword ptr ds:[unk_c17048]
fstp dword ptr [esi + 0Ch]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
