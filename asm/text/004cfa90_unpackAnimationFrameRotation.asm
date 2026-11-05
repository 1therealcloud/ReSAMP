.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858bfc:byte
public _unpackAnimationFrameRotation
.text segment byte public use32 'CODE'
_unpackAnimationFrameRotation:
mov eax, dword ptr [esp + 8]
movsx ecx, word ptr [eax]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [esp + 4]
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx]
movsx edx, word ptr [eax + 2]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx + 4]
movsx edx, word ptr [eax + 4]
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx + 8]
movsx eax, word ptr [eax + 6]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [ecx + 0Ch]
ret
db 090h,090h,090h,090h,090h
.text ends
end
