.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__IsProcessorFeaturePresent@4:byte
extern sub_7819ca:near
public sub_781a6f
public loc_781a7c
.text segment byte public use32 'CODE'
sub_781a6f:
cmp dword ptr [esp + 4], 0Ah
je short loc_781a7c
jmp dword ptr ds:[__imp__IsProcessorFeaturePresent@4]
loc_781a7c:
call near ptr sub_7819ca
and eax, 8
ret 4
.text ends
end
