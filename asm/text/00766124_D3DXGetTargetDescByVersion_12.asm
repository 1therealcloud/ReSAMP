.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _g_Targets:byte
extern aVs_3_0:byte
extern unk_875418:byte
public _D3DXGetTargetDescByVersion@12
public loc_76612c
public loc_766145
public loc_766151
public loc_766154
public loc_76616c
.text segment byte public use32 'CODE'
_D3DXGetTargetDescByVersion@12:
push 026h
pop ecx
mov eax, offset aVs_3_0
loc_76612c:
mov edx, dword ptr [eax - 010h]
sub eax, 0Ch
dec ecx
cmp edx, dword ptr [esp + 4]
jne short loc_766145
mov edx, dword ptr [eax]
and edx, dword ptr [esp + 8]
cmp edx, dword ptr [esp + 8]
je short loc_766154
loc_766145:
cmp eax, offset unk_875418
ja short loc_76612c
mov eax, 080004005h
loc_766151:
ret 0Ch
loc_766154:
push edi
mov edi, dword ptr [esp + 010h]
test edi, edi
je short loc_76616c
push esi
lea esi, [ecx + ecx*2]
lea esi, [esi*4 + _g_Targets]
movsd
movsd
movsd
pop esi
loc_76616c:
xor eax, eax
pop edi
jmp short loc_766151
.text ends
end
