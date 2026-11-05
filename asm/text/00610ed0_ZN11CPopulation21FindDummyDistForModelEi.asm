.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_SAMSITE:byte
extern MI_SAMSITE2:byte
extern unk_858a14:byte
extern unk_859a98:byte
public _ZN11CPopulation21FindDummyDistForModelEi
public loc_610ef1
.text segment byte public use32 'CODE'
_ZN11CPopulation21FindDummyDistForModelEi:
movzx ecx, word ptr ds:[MI_SAMSITE]
mov eax, dword ptr [esp + 4]
cmp eax, ecx
je short loc_610ef1
movzx edx, word ptr ds:[MI_SAMSITE2]
cmp eax, edx
je short loc_610ef1
fld dword ptr ds:[unk_858a14]
ret
loc_610ef1:
fld dword ptr ds:[unk_859a98]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
