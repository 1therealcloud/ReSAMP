.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3594:byte
public _xcptlookup
public loc_82d703
public loc_82d714
public loc_82d723
public loc_82d725
.text segment byte public use32 'CODE'
_xcptlookup:
mov ecx, dword ptr ds:[unk_8e3594]
mov eax, edx
push edi
loc_82d703:
cmp dword ptr [eax], esi
je short loc_82d714
lea edi, [ecx + ecx*2]
add eax, 0Ch
lea edi, [edx + edi*4]
cmp eax, edi
jb short loc_82d703
loc_82d714:
lea ecx, [ecx + ecx*2]
lea ecx, [edx + ecx*4]
cmp eax, ecx
pop edi
jae short loc_82d723
cmp dword ptr [eax], esi
je short loc_82d725
loc_82d723:
xor eax, eax
loc_82d725:
ret
.text ends
end
