.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwD3D9LightsEqual
public loc_7fa90b
public loc_7fa913
public loc_7fa918
public loc_7fa970
public loc_7fa99c
.text segment byte public use32 'CODE'
__rwD3D9LightsEqual:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
push esi
push edi
mov edx, dword ptr [eax]
mov esi, dword ptr [ecx]
cmp edx, esi
jne short loc_7fa913
mov esi, dword ptr [eax + 4]
mov edi, dword ptr [ecx + 4]
cmp esi, edi
jne short loc_7fa913
mov esi, dword ptr [eax + 8]
mov edi, dword ptr [ecx + 8]
cmp esi, edi
jne short loc_7fa913
mov esi, dword ptr [eax + 0Ch]
mov edi, dword ptr [ecx + 0Ch]
cmp esi, edi
jne short loc_7fa913
dec edx
je near ptr loc_7fa970
dec edx
je short loc_7fa918
dec edx
jne near ptr loc_7fa99c
mov edx, dword ptr [eax + 040h]
mov esi, dword ptr [ecx + 040h]
cmp edx, esi
jne short loc_7fa913
mov edx, dword ptr [eax + 044h]
mov esi, dword ptr [ecx + 044h]
cmp edx, esi
jne short loc_7fa913
mov eax, dword ptr [eax + 048h]
mov edx, dword ptr [ecx + 048h]
loc_7fa90b:
cmp eax, edx
je near ptr loc_7fa99c
loc_7fa913:
pop edi
xor eax, eax
pop esi
ret
loc_7fa918:
mov edx, dword ptr [eax + 034h]
mov esi, dword ptr [ecx + 034h]
cmp edx, esi
jne short loc_7fa913
mov edx, dword ptr [eax + 038h]
mov esi, dword ptr [ecx + 038h]
cmp edx, esi
jne short loc_7fa913
mov edx, dword ptr [eax + 03Ch]
mov esi, dword ptr [ecx + 03Ch]
cmp edx, esi
jne short loc_7fa913
mov edx, dword ptr [eax + 040h]
mov esi, dword ptr [ecx + 040h]
cmp edx, esi
jne short loc_7fa913
mov edx, dword ptr [eax + 044h]
mov esi, dword ptr [ecx + 044h]
cmp edx, esi
jne short loc_7fa913
mov edx, dword ptr [eax + 048h]
mov esi, dword ptr [ecx + 048h]
cmp edx, esi
jne short loc_7fa913
mov edx, dword ptr [eax + 04Ch]
mov esi, dword ptr [ecx + 04Ch]
cmp edx, esi
jne short loc_7fa913
mov edx, dword ptr [eax + 060h]
mov esi, dword ptr [ecx + 060h]
cmp edx, esi
jne short loc_7fa913
mov eax, dword ptr [eax + 064h]
mov edx, dword ptr [ecx + 064h]
jmp short loc_7fa90b
loc_7fa970:
mov edx, dword ptr [eax + 034h]
mov esi, dword ptr [ecx + 034h]
cmp edx, esi
jne short loc_7fa913
mov edx, dword ptr [eax + 038h]
mov esi, dword ptr [ecx + 038h]
cmp edx, esi
jne short loc_7fa913
mov edx, dword ptr [eax + 03Ch]
mov esi, dword ptr [ecx + 03Ch]
cmp edx, esi
jne short loc_7fa913
mov eax, dword ptr [eax + 04Ch]
mov edx, dword ptr [ecx + 04Ch]
cmp eax, edx
jne near ptr loc_7fa913
loc_7fa99c:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
