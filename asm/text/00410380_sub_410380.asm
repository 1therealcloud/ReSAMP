.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_95ede6:byte
public _sub_410380
.text segment byte public use32 'CODE'
_sub_410380:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*4]
movzx eax, byte ptr [eax*4 + unk_95ede6]
ret
.text ends
end
