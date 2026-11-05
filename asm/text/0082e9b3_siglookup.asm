.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3594:byte
public _siglookup
public loc_82e9bc
public loc_82e9ce
public loc_82e9de
public loc_82e9e0
.text segment byte public use32 'CODE'
_siglookup:
mov ecx, dword ptr ds:[unk_8e3594]
mov eax, edx
push edi
loc_82e9bc:
cmp dword ptr [eax + 4], esi
je short loc_82e9ce
lea edi, [ecx + ecx*2]
add eax, 0Ch
lea edi, [edx + edi*4]
cmp eax, edi
jb short loc_82e9bc
loc_82e9ce:
lea ecx, [ecx + ecx*2]
lea ecx, [edx + ecx*4]
cmp eax, ecx
pop edi
jae short loc_82e9de
cmp dword ptr [eax + 4], esi
je short loc_82e9e0
loc_82e9de:
xor eax, eax
loc_82e9e0:
ret
.text ends
end
