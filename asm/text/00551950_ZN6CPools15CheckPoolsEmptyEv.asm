.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _printf:near
extern aOffendingObjec:byte
extern aPoolsHaveBeenC:byte
public _ZN6CPools15CheckPoolsEmptyEv
public loc_551970
public loc_5519a1
public loc_5519aa
public loc_5519af
public loc_5519b2
public loc_5519da
public loc_5519e0
.text segment byte public use32 'CODE'
_ZN6CPools15CheckPoolsEmptyEv:
push ebx
mov ebx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
je near ptr loc_5519e0
push ebp
mov ebp, edi
push esi
imul ebp, ebp, 019Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_551970:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 019Ch
test cl, cl
js short loc_5519da
mov eax, dword ptr [ebx]
add eax, ebp
je short loc_5519da
cmp byte ptr [eax + 013Ch], 5
jne short loc_5519da
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_5519aa
lea esi, [eax + 4]
lea edx, [eax + 4]
loc_5519a1:
test ecx, ecx
je short loc_5519af
add ecx, 030h
jmp short loc_5519b2
loc_5519aa:
lea edx, [ecx + 030h]
jmp short loc_5519a1
loc_5519af:
lea ecx, [eax + 4]
loc_5519b2:
fld dword ptr [esi + 8]
sub esp, 018h
fstp qword ptr [esp + 010h]
fld dword ptr [edx + 4]
fstp qword ptr [esp + 8]
fld dword ptr [ecx]
movsx ecx, word ptr [eax + 022h]
fstp qword ptr [esp]
push ecx
push offset aOffendingObjec
call near ptr _printf
add esp, 020h
loc_5519da:
test edi, edi
jne short loc_551970
pop esi
pop ebp
loc_5519e0:
push offset aPoolsHaveBeenC
call near ptr _printf
add esp, 4
pop edi
pop ebx
ret
.text ends
end
