.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN4Fx_c8AddGlassER7CVectorR6RwRGBAfi:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _rand:near
extern g_fx:byte
extern sub_506ee0:near
extern unk_858b38:byte
extern unk_858c58:byte
extern unk_858c7c:byte
extern unk_858cec:byte
extern unk_858f9c:byte
public _ZN17CFallingGlassPane6UpdateEv
public loc_71aa78
public loc_71aaa8
public loc_71ac9b
.text segment byte public use32 'CODE'
_ZN17CFallingGlassPane6UpdateEv:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub esp, 020h
push esi
mov esi, ecx
cmp eax, dword ptr [esi + 060h]
jb near ptr loc_71ac9b
mov al, byte ptr [esi + 06Fh]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
test al, al
fmul dword ptr [esi + 048h]
je short loc_71aa78
fmul dword ptr ds:[unk_858f9c]
fadd dword ptr [esi + 030h]
fstp dword ptr [esi + 030h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 04Ch]
fmul dword ptr ds:[unk_858f9c]
fadd dword ptr [esi + 034h]
fstp dword ptr [esi + 034h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 050h]
fmul dword ptr ds:[unk_858f9c]
fadd dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858c58]
jmp short loc_71aaa8
loc_71aa78:
fadd dword ptr [esi + 030h]
fstp dword ptr [esi + 030h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 04Ch]
fadd dword ptr [esi + 034h]
fstp dword ptr [esi + 034h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 050h]
fadd dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
loc_71aaa8:
fsubr dword ptr [esi + 050h]
push ebx
push edi
push esi
lea edi, [esi + 054h]
fstp dword ptr [esi + 050h]
lea ecx, [esp + 018h]
push edi
push ecx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 020h]
fadd dword ptr [esi]
lea ebx, [esi + 010h]
push ebx
lea edx, [esp + 030h]
fstp dword ptr [esi]
push edi
fld dword ptr [esp + 02Ch]
push edx
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [esp + 034h]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
call near ptr _Z12CrossProductRK7CVectorS1_
mov ecx, dword ptr [eax]
mov dword ptr [esp + 02Ch], ecx
fld dword ptr [esp + 02Ch]
fadd dword ptr [ebx]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 030h], edx
mov eax, dword ptr [eax + 8]
fstp dword ptr [ebx]
mov dword ptr [esp + 034h], eax
fld dword ptr [esp + 030h]
lea ebx, [esi + 020h]
fadd dword ptr [esi + 014h]
push ebx
lea ecx, [esp + 03Ch]
push edi
fstp dword ptr [esi + 014h]
push ecx
fld dword ptr [esp + 040h]
fadd dword ptr [esi + 018h]
fstp dword ptr [esi + 018h]
call near ptr _Z12CrossProductRK7CVectorS1_
mov edx, dword ptr [eax]
mov dword ptr [esp + 038h], edx
fld dword ptr [esp + 038h]
fadd dword ptr [ebx]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 03Ch], ecx
mov edx, dword ptr [eax + 8]
fstp dword ptr [ebx]
mov dword ptr [esp + 040h], edx
fld dword ptr [esp + 03Ch]
add esp, 024h
fadd dword ptr [esi + 024h]
pop edi
pop ebx
fstp dword ptr [esi + 024h]
fld dword ptr [esp + 014h]
fadd dword ptr [esi + 028h]
fstp dword ptr [esi + 028h]
fld dword ptr [esi + 038h]
fcomp dword ptr [esi + 064h]
fnstsw ax
test ah, 5
jp near ptr loc_71ac9b
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [esi + 034h]
mov edx, dword ptr [esi + 064h]
mov dword ptr [esp + 018h], eax
lea eax, [esp + 018h]
push eax
mov dword ptr [esp + 020h], ecx
push 07Fh
mov ecx, offset AudioEngine
mov byte ptr [esi + 06Dh], 0
mov dword ptr [esp + 028h], edx
call near ptr sub_506ee0
mov al, byte ptr [esi + 06Fh]
test al, al
jne near ptr loc_71ac9b
mov al, 0FFh
mov byte ptr [esp + 4], al
mov byte ptr [esp + 5], al
mov byte ptr [esp + 6], al
mov byte ptr [esp + 7], 020h
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
push 1
push ecx
lea ecx, [esp + 0Ch]
fmul dword ptr ds:[unk_858c7c]
lea edx, [esp + 020h]
fmul dword ptr ds:[unk_858cec]
fadd dword ptr ds:[unk_858b38]
fstp dword ptr [esp]
push ecx
push edx
mov ecx, offset g_fx
call near ptr _ZN4Fx_c8AddGlassER7CVectorR6RwRGBAfi
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
push 1
push ecx
lea eax, [esp + 0Ch]
fmul dword ptr ds:[unk_858c7c]
lea ecx, [esp + 020h]
fmul dword ptr ds:[unk_858cec]
fadd dword ptr ds:[unk_858b38]
fstp dword ptr [esp]
push eax
push ecx
mov ecx, offset g_fx
call near ptr _ZN4Fx_c8AddGlassER7CVectorR6RwRGBAfi
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
push 1
push ecx
lea edx, [esp + 0Ch]
fmul dword ptr ds:[unk_858c7c]
lea eax, [esp + 020h]
mov ecx, offset g_fx
fmul dword ptr ds:[unk_858cec]
fadd dword ptr ds:[unk_858b38]
fstp dword ptr [esp]
push edx
push eax
call near ptr _ZN4Fx_c8AddGlassER7CVectorR6RwRGBAfi
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
push 1
push ecx
lea ecx, [esp + 0Ch]
fmul dword ptr ds:[unk_858c7c]
lea edx, [esp + 020h]
fmul dword ptr ds:[unk_858cec]
fadd dword ptr ds:[unk_858b38]
fstp dword ptr [esp]
push ecx
push edx
mov ecx, offset g_fx
call near ptr _ZN4Fx_c8AddGlassER7CVectorR6RwRGBAfi
loc_71ac9b:
pop esi
add esp, 020h
ret
.text ends
end
