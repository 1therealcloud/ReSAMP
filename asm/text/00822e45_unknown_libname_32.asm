.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0exception@@QAE@ABQBD@Z:near
extern ??0exception@@QAE@ABV0@@Z:near
extern aUnknownException:byte
extern unk_887ea0:byte
public unknown_libname_32
public loc_822e51
.text segment byte public use32 'CODE'
unknown_libname_32:
mov eax, dword ptr [ecx + 4]
test eax, eax
jne short loc_822e51
mov eax, offset aUnknownException
loc_822e51:
ret
push esi
lea eax, [esp + 8]
push eax
mov esi, ecx
call near ptr ??0exception@@QAE@ABQBD@Z
mov dword ptr [esi], offset unk_887ea0
mov eax, esi
pop esi
ret 4
push esi
push dword ptr [esp + 8]
mov esi, ecx
call near ptr ??0exception@@QAE@ABV0@@Z
mov dword ptr [esi], offset unk_887ea0
mov eax, esi
pop esi
ret 4
.text ends
end
