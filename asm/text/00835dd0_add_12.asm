.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___addl:near
public ___add_12
public loc_835e02
public loc_835e1a
.text segment byte public use32 'CODE'
___add_12:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
push esi
push dword ptr [edi]
push dword ptr [esi]
call near ptr ___addl
add esp, 0Ch
test eax, eax
je short loc_835e02
lea eax, [esi + 4]
push eax
push 1
push dword ptr [eax]
call near ptr ___addl
add esp, 0Ch
test eax, eax
je short loc_835e02
inc dword ptr [esi + 8]
loc_835e02:
lea eax, [esi + 4]
push eax
push dword ptr [edi + 4]
push dword ptr [eax]
call near ptr ___addl
add esp, 0Ch
test eax, eax
je short loc_835e1a
inc dword ptr [esi + 8]
loc_835e1a:
lea eax, [esi + 8]
push eax
push dword ptr [edi + 8]
push dword ptr [eax]
call near ptr ___addl
add esp, 0Ch
pop edi
pop esi
ret
.text ends
end
