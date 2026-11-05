.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE:byte
public _ZN24CCustomCarEnvMapPipeline24pluginEnvAtmDestructorCBEPvii
public loc_5d976b
public loc_5d9772
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline24pluginEnvAtmDestructorCBEPvii:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + edi*1]
test eax, eax
je short loc_5d9772
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE]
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
jge short loc_5d976b
mov dword ptr [ecx + 0Ch], edx
loc_5d976b:
mov dword ptr [esi + edi*1], 0
loc_5d9772:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
