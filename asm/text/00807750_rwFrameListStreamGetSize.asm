.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryGetSize:near
extern _frameTKList:byte
public __rwFrameListStreamGetSize
public loc_807770
public loc_80778f
.text segment byte public use32 'CODE'
__rwFrameListStreamGetSize:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
xor esi, esi
mov eax, dword ptr [ebx + 4]
push edi
lea ecx, [eax*8]
sub ecx, eax
test eax, eax
lea edi, [ecx*8 + 010h]
jle short loc_80778f
loc_807770:
mov edx, dword ptr [ebx]
mov eax, dword ptr [edx + esi*4]
push eax
push offset _frameTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
lea edi, [edi + eax*1 + 0Ch]
mov eax, dword ptr [ebx + 4]
inc esi
cmp esi, eax
jl short loc_807770
loc_80778f:
mov eax, edi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
