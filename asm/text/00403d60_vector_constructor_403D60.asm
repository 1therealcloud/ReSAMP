.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public vector_constructor_403D60
public loc_403d80
public loc_403d8d
.text segment byte public use32 'CODE'
vector_constructor_403D60:
mov eax, dword ptr [esp + 0Ch]
dec eax
js short loc_403d8d
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
push edi
lea edi, [eax + 1]
nop
nop
nop
nop
nop
nop
loc_403d80:
mov ecx, esi
call ebx
add esi, ebp
dec edi
jne short loc_403d80
pop edi
pop esi
pop ebp
pop ebx
loc_403d8d:
ret 010h
.text ends
end
