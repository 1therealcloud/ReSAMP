.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6040d0:near
public sub_606f80
public loc_606fed
public loc_607002
.text segment byte public use32 'CODE'
sub_606f80:
mov edx, dword ptr [esp + 8]
mov edx, dword ptr [ecx + edx*4 + 0C034h]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 02C8h]
cmp eax, -1
mov dword ptr [esp + 8], 0C8h
jne short loc_607002
mov al, byte ptr [esi + 02D0h]
imul edx, edx, 03Ch
cmp al, 1
lea eax, [esp + 024h]
push eax
lea eax, [esp + 0Ch]
push eax
mov eax, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 02Ch]
push eax
jne short loc_606fed
lea ecx, [edx + ecx*1 + 0E824h]
call near ptr sub_6040d0
movsx eax, word ptr [esp + 8]
pop esi
ret 020h
loc_606fed:
lea ecx, [edx + ecx*1 + 0DE88h]
call near ptr sub_6040d0
movsx eax, word ptr [esp + 8]
pop esi
ret 020h
loc_607002:
imul eax, eax, 029h
lea esi, [esp + 024h]
push esi
lea esi, [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 02Ch]
push esi
mov esi, dword ptr [esp + 02Ch]
push esi
mov esi, dword ptr [esp + 02Ch]
push esi
mov esi, dword ptr [esp + 02Ch]
add eax, edx
imul eax, eax, 03Ch
push esi
mov esi, dword ptr [esp + 02Ch]
push esi
mov esi, dword ptr [esp + 02Ch]
push esi
lea ecx, [eax + ecx*1 + 4]
call near ptr sub_6040d0
movsx eax, word ptr [esp + 8]
pop esi
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
