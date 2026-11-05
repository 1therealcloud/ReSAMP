.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _floor:near
extern unk_858c54:byte
extern unk_858f44:byte
public _ZN15CAEAudioUtility20ConvertFromBytesToMSEjjt
public loc_4d9f02
public loc_4d9f1e
.text segment byte public use32 'CODE'
_ZN15CAEAudioUtility20ConvertFromBytesToMSEjjt:
mov eax, dword ptr [esp + 4]
fild dword ptr [esp + 4]
test eax, eax
jge short loc_4d9f02
fadd dword ptr ds:[unk_858c54]
loc_4d9f02:
movzx ecx, word ptr [esp + 0Ch]
imul ecx, dword ptr [esp + 8]
test ecx, ecx
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
jge short loc_4d9f1e
fadd dword ptr ds:[unk_858c54]
loc_4d9f1e:
fmul dword ptr ds:[unk_858f44]
sub esp, 8
fdivp st(1), st(0)
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
