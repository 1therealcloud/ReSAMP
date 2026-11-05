.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _floor:near
extern unk_858c54:byte
extern unk_858f44:byte
public _ZN15CAEAudioUtility20ConvertFromMSToBytesEjjt
public loc_4d9f5f
public loc_4d9f77
.text segment byte public use32 'CODE'
_ZN15CAEAudioUtility20ConvertFromMSToBytesEjjt:
push esi
movzx esi, word ptr [esp + 010h]
mov eax, esi
imul eax, dword ptr [esp + 0Ch]
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_4d9f5f
fadd dword ptr ds:[unk_858c54]
loc_4d9f5f:
fmul dword ptr ds:[unk_858f44]
mov ecx, dword ptr [esp + 8]
test ecx, ecx
fild dword ptr [esp + 8]
jge short loc_4d9f77
fadd dword ptr ds:[unk_858c54]
loc_4d9f77:
fmulp st(1), st(0)
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ecx, eax
cdq
add esi, esi
idiv esi
pop esi
mov eax, edx
add eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
