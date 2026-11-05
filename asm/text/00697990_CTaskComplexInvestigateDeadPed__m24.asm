.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern sub_696f90:near
extern unk_858b14:byte
extern unk_86eaa8:byte
public CTaskComplexInvestigateDeadPed__m24
public loc_6979a4
public loc_6979a7
.text segment byte public use32 'CODE'
CTaskComplexInvestigateDeadPed__m24:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov esi, ecx
je short loc_6979a4
add eax, 030h
jmp short loc_6979a7
loc_6979a4:
lea eax, [edi + 4]
loc_6979a7:
mov edx, dword ptr [eax]
lea ecx, [esi + 02Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_86eaa8]
call near ptr __ftol2
mov ecx, 01388h
sub ecx, eax
push edi
mov dword ptr [esi + 038h], ecx
push 0CBh
mov ecx, esi
call near ptr sub_696f90
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
