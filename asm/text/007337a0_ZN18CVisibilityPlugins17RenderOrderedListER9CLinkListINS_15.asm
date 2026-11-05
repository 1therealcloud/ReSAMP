.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN18CVisibilityPlugins17RenderOrderedListER9CLinkListINS_15AlphaObjectInfoEE
public loc_7337b0
public loc_7337c4
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins17RenderOrderedListER9CLinkListINS_15AlphaObjectInfoEE:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [edi + 020h]
cmp esi, edi
je short loc_7337c4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7337b0:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
push eax
push ecx
call dword ptr [esi + 4]
mov esi, dword ptr [esi + 0Ch]
add esp, 8
cmp esi, edi
jne short loc_7337b0
loc_7337c4:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
