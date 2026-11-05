.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE:byte
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE:byte
public _ZN24CCustomCarEnvMapPipeline24pluginEnvMatDestructorCBEPvii
public loc_5d95f2
public loc_5d95f9
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline24pluginEnvMatDestructorCBEPvii:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + edi*1]
cmp eax, offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
je short loc_5d95f9
test eax, eax
je short loc_5d95f9
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeMatDataPoolE]
sub eax, dword ptr [ecx]
mov edx, eax
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [ecx + 4]
add eax, edx
or byte ptr [eax], 080h
cmp edx, dword ptr [ecx + 0Ch]
jge short loc_5d95f2
mov dword ptr [ecx + 0Ch], edx
loc_5d95f2:
mov dword ptr [esi + edi*1], 0
loc_5d95f9:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h
.text ends
end
