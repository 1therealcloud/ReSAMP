.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
public _Z20IsObjectPointerValidP7CObject
public loc_5a2c53
public loc_5a2c58
public loc_5a2c6e
.text segment byte public use32 'CODE'
_Z20IsObjectPointerValidP7CObject:
push esi
mov esi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edx, dword ptr [esi]
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, edi
sub ecx, edx
mov eax, 013E22CBDh
imul ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_5a2c53
cmp edx, dword ptr [esi + 8]
jge short loc_5a2c53
mov ecx, dword ptr [esi + 4]
cmp byte ptr [edx + ecx*1], 0
jns short loc_5a2c58
loc_5a2c53:
pop edi
xor al, al
pop esi
ret
loc_5a2c58:
mov eax, dword ptr [edi + 01Ch]
test ah, 1
jne short loc_5a2c6e
mov eax, dword ptr [edi + 0B0h]
test eax, eax
pop edi
setne al
pop esi
ret
loc_5a2c6e:
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
