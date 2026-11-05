.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpTriStripPolygonFollowStrip
public loc_75c34a
public loc_75c35c
public loc_75c369
public loc_75c377
.text segment byte public use32 'CODE'
_RpTriStripPolygonFollowStrip:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
push edi
mov edi, dword ptr [ebx + 018h]
xor eax, eax
xor edx, edx
test edi, edi
jbe short loc_75c377
mov ebp, dword ptr [esp + 018h]
lea esi, [ebx + 01Ch]
loc_75c34a:
mov ecx, dword ptr [esi]
cmp dword ptr [ecx + 01Ch], 0
je short loc_75c35c
cmp ebp, dword ptr [ecx + 010h]
je short loc_75c35c
cmp ebp, dword ptr [ecx + 014h]
jne short loc_75c369
loc_75c35c:
inc edx
add esi, 4
cmp edx, edi
jb short loc_75c34a
pop edi
pop esi
pop ebp
pop ebx
ret
loc_75c369:
mov edx, dword ptr [ebx + edx*4 + 01Ch]
mov eax, dword ptr [edx + 010h]
cmp ebx, eax
jne short loc_75c377
mov eax, dword ptr [edx + 014h]
loc_75c377:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
