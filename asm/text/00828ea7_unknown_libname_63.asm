.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_83365f:near
public unknown_libname_63
public loc_828eb0
public loc_828ee1
.text segment byte public use32 'CODE'
unknown_libname_63:
push ebp
mov ebp, esp
add esp, -020h
mov dword ptr [ebp - 020h], eax
loc_828eb0:
fstp qword ptr [ebp - 8]
mov dword ptr [ebp - 01Ch], ecx
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 014h]
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 014h], ecx
lea eax, [ebp + 8]
lea ecx, [ebp - 020h]
push eax
push ecx
push edx
call near ptr sub_83365f
add esp, 0Ch
fld qword ptr [ebp - 8]
cmp word ptr [ebp + 8], 027Fh
je short loc_828ee1
fldcw word ptr [ebp + 8]
loc_828ee1:
leave
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
