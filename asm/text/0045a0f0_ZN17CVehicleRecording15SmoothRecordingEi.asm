.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858b8c:byte
extern unk_858c54:byte
extern unk_97d884:byte
extern unk_97d888:byte
public _ZN17CVehicleRecording15SmoothRecordingEi
public loc_45a118
public loc_45a12f
public loc_45a152
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording15SmoothRecordingEi:
push edi
mov edi, dword ptr [esp + 8]
shl edi, 4
mov ecx, dword ptr [edi + unk_97d888]
mov eax, dword ptr [edi + unk_97d884]
sub ecx, 020h
cmp ecx, 020h
jbe short loc_45a152
push ebx
mov ebx, 0FFFFFFE0h
push esi
lea esi, [eax + 040h]
sub ebx, eax
loc_45a118:
mov edx, dword ptr [esi - 040h]
add edx, dword ptr [esi]
test edx, edx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
jge short loc_45a12f
fadd dword ptr ds:[unk_858c54]
loc_45a12f:
fmul dword ptr ds:[unk_858b8c]
call near ptr __ftol2
mov dword ptr [esi - 020h], eax
mov ecx, dword ptr [edi + unk_97d888]
add esi, 020h
lea eax, [ebx + esi*1]
sub ecx, 020h
cmp eax, ecx
jb short loc_45a118
pop esi
pop ebx
loc_45a152:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
