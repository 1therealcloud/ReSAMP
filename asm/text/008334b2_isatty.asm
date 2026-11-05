.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9c2fc:byte
extern unk_c9c300:byte
public __isatty
public loc_8334c1
.text segment byte public use32 'CODE'
__isatty:
mov eax, dword ptr [esp + 4]
cmp eax, dword ptr ds:[unk_c9c2fc]
jb short loc_8334c1
xor eax, eax
ret
loc_8334c1:
mov ecx, eax
and eax, 01Fh
sar ecx, 5
mov ecx, dword ptr [ecx*4 + unk_c9c300]
lea eax, [eax + eax*8]
movsx eax, byte ptr [ecx + eax*4 + 4]
and eax, 040h
ret
.text ends
end
