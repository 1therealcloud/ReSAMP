.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCover11m_NumPointsE:byte
public _sub_698DB0
public loc_698dcf
.text segment byte public use32 'CODE'
_sub_698DB0:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax]
test cl, cl
jle short loc_698dcf
cmp cl, 3
jg short loc_698dcf
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
jne short loc_698dcf
mov byte ptr [eax], 0
dec dword ptr ds:[_ZN6CCover11m_NumPointsE]
loc_698dcf:
ret
.text ends
end
