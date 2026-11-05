.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CReferences5aRefsE:byte
extern unk_ba1760:byte
extern unk_ba1768:byte
public _ZN11CReferences4InitEv
public loc_5719c0
.text segment byte public use32 'CODE'
_ZN11CReferences4InitEv:
mov eax, offset _ZN11CReferences5aRefsE
mov dword ptr ds:[unk_ba1768], eax
mov edx, 0BB8h
nop
loc_5719c0:
dec edx
lea ecx, [eax + 8]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], 0
mov eax, ecx
jne short loc_5719c0
mov dword ptr ds:[unk_ba1760], 0
ret
db 090h,090h,090h,090h
.text ends
end
