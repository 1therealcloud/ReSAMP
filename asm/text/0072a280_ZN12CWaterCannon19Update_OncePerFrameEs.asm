.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManager24ExtinguishPointWithWaterE7CVectorff:near
extern _ZN12CWaterCannon8PushPedsEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern gFireManager:byte
extern unk_859ce0:byte
public _ZN12CWaterCannon19Update_OncePerFrameEs
public loc_72a2ac
public loc_72a2bb
public loc_72a2d0
public loc_72a32b
public loc_72a340
public loc_72a370
public loc_72a38e
public loc_72a390
public loc_72a3ab
.text segment byte public use32 'CODE'
_ZN12CWaterCannon19Update_OncePerFrameEs:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 096h
cmp ecx, eax
jbe short loc_72a2bb
movsx eax, word ptr [edi + 4]
inc eax
and eax, 08000001Fh
jns short loc_72a2ac
dec eax
or eax, 0FFFFFFE0h
inc eax
loc_72a2ac:
movsx ecx, ax
mov word ptr [edi + 4], ax
mov byte ptr [ecx + edi*1 + 030Ch], 0
loc_72a2bb:
lea ebx, [edi + 030Ch]
mov ecx, ebx
lea eax, [edi + 010h]
mov edx, 020h
jmp short loc_72a2d0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72a2d0:
cmp byte ptr [ecx], 0
je short loc_72a32b
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_859ce0]
fsubr dword ptr [eax + 0184h]
fstp dword ptr [eax + 0184h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax + 017Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax + 0180h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax + 0184h]
fstp dword ptr [esp + 018h]
fxch st(1)
fadd dword ptr [eax - 4]
fstp dword ptr [eax - 4]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
loc_72a32b:
inc ecx
add eax, 0Ch
dec edx
jne short loc_72a2d0
lea esi, [edi + 0Ch]
mov ebp, 020h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_72a340:
cmp byte ptr [ebx], 0
je short loc_72a370
push 03F000000h
push 040000000h
sub esp, 0Ch
mov edx, esi
mov ecx, dword ptr [edx]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov ecx, offset gFireManager
mov dword ptr [eax + 8], edx
call near ptr _ZN12CFireManager24ExtinguishPointWithWaterE7CVectorff
loc_72a370:
inc ebx
add esi, 0Ch
dec ebp
jne short loc_72a340
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
add eax, ecx
test al, 3
jne short loc_72a38e
mov ecx, edi
call near ptr _ZN12CWaterCannon8PushPedsEv
loc_72a38e:
xor eax, eax
loc_72a390:
movsx edx, ax
mov cl, byte ptr [edx + edi*1 + 030Ch]
test cl, cl
jne short loc_72a3ab
inc eax
db 066h,03Dh,020h,00h ; cmp ax, 0x20
jl short loc_72a390
mov dword ptr [edi], 0
loc_72a3ab:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
