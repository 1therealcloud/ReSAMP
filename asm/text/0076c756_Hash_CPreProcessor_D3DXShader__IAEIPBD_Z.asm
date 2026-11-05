.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?Hash@CPreProcessor@D3DXShader@@IAEIPBD@Z
public loc_76c75e
public loc_76c766
.text segment byte public use32 'CODE'
?Hash@CPreProcessor@D3DXShader@@IAEIPBD@Z:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_76c766
loc_76c75e:
cmp byte ptr [eax], 0
je short loc_76c766
inc eax
jmp short loc_76c75e
loc_76c766:
xor eax, eax
ret 4
.text ends
end
