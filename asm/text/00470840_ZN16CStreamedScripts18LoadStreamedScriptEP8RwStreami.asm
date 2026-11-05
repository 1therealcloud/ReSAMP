.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _ZN11CTheScripts26CheckStreamedScriptVersionEP8RwStreamPc:near
extern _Znaj:near
extern aUnkown:byte
public _ZN16CStreamedScripts18LoadStreamedScriptEP8RwStreami
public loc_47085f
.text segment byte public use32 'CODE'
_ZN16CStreamedScripts18LoadStreamedScriptEP8RwStreami:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push offset aUnkown
push edi
mov esi, ecx
call near ptr _ZN11CTheScripts26CheckStreamedScriptVersionEP8RwStreamPc
add esp, 8
test al, al
jne short loc_47085f
pop edi
pop esi
ret 8
loc_47085f:
mov eax, dword ptr [esp + 010h]
shl eax, 5
mov ecx, dword ptr [eax + esi*1 + 01Ch]
add esi, eax
push ecx
call near ptr _Znaj
mov edx, dword ptr [esi + 01Ch]
push edx
push eax
push edi
mov dword ptr [esi], eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 010h
pop edi
mov al, 1
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
