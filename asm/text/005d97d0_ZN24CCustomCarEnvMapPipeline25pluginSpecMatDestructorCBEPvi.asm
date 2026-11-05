.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE:byte
extern _ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE:byte
public _ZN24CCustomCarEnvMapPipeline25pluginSpecMatDestructorCBEPvii
public loc_5d97fd
public loc_5d981a
public loc_5d9820
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline25pluginSpecMatDestructorCBEPvii:
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE]
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [eax + ebx*1]
test esi, esi
push edi
lea edi, [eax + ebx*1]
je short loc_5d9820
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_5d97fd
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 4], 0
loc_5d97fd:
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline25m_gSpecMapPipeMatDataPoolE]
sub esi, dword ptr [eax]
mov edx, dword ptr [eax + 4]
sar esi, 3
mov ecx, eax
lea eax, [edx + esi*1]
or byte ptr [eax], 080h
cmp esi, dword ptr [ecx + 0Ch]
jge short loc_5d981a
mov dword ptr [ecx + 0Ch], esi
loc_5d981a:
mov dword ptr [edi], 0
loc_5d9820:
pop edi
pop esi
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
