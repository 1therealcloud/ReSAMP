.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem15ActivateOneItemEhhh
public loc_581b50
public loc_581b74
public loc_581b89
public loc_581bb0
public loc_581bd4
public loc_581be9
public loc_581c0a
.text segment byte public use32 'CODE'
_ZN11CMenuSystem15ActivateOneItemEhhh:
movzx eax, byte ptr [esp + 8]
mov dl, byte ptr [esp + 0Ch]
push esi
movzx esi, byte ptr [esp + 8]
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov byte ptr [eax + ecx*1 + 03D6h], dl
push edi
mov edi, edi
loc_581b50:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [eax + 0415h]
movsx ecx, dl
cmp byte ptr [ecx + eax*1 + 03D6h], 0
je short loc_581b74
lea edi, [ecx + ecx*4]
cmp byte ptr [eax + edi*2 + 041h], 0
jne short loc_581b89
loc_581b74:
movzx edi, byte ptr [eax + 03F6h]
cmp ecx, edi
jge short loc_581b89
inc dl
mov byte ptr [eax + 0415h], dl
jmp short loc_581b50
loc_581b89:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
movzx ecx, byte ptr [eax + 03F6h]
movsx edx, byte ptr [eax + 0415h]
cmp edx, ecx
jl short loc_581be9
mov byte ptr [eax + 0415h], 0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_581bb0:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [eax + 0415h]
movsx ecx, dl
cmp byte ptr [ecx + eax*1 + 03D6h], 0
je short loc_581bd4
lea edi, [ecx + ecx*4]
cmp byte ptr [eax + edi*2 + 041h], 0
jne short loc_581be9
loc_581bd4:
movzx edi, byte ptr [eax + 03F6h]
cmp ecx, edi
jge short loc_581be9
inc dl
mov byte ptr [eax + 0415h], dl
jmp short loc_581bb0
loc_581be9:
mov esi, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
movzx eax, byte ptr [esi + 03F6h]
movsx ecx, byte ptr [esi + 0415h]
cmp ecx, eax
pop edi
jl short loc_581c0a
mov byte ptr [esi + 0415h], 0
loc_581c0a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
