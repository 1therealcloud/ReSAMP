.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameRotateP7RwFramePK5RwV3df15RwOpCombineType:near
extern _ZN13CShadowCamera8SetLightEP7RpLight:near
public _ZN15CRealTimeShadow18SetLightPropertiesEffb
public loc_70594b
public loc_705986
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadow18SetLightPropertiesEffb:
sub esp, 018h
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 028h]
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 03F800000h
mov dword ptr [esp + 010h], 0
mov esi, dword ptr [eax + 4]
test esi, esi
jne short loc_70594b
pop edi
xor eax, eax
pop esi
add esp, 018h
ret 0Ch
loc_70594b:
mov ecx, dword ptr [esp + 024h]
push 0
push ecx
lea edx, [esp + 010h]
push edx
push esi
call near ptr _Z13RwFrameRotateP7RwFramePK5RwV3df15RwOpCombineType
push 2
push 0C2B40000h
lea eax, [esp + 02Ch]
push eax
push esi
call near ptr _Z13RwFrameRotateP7RwFramePK5RwV3df15RwOpCombineType
mov al, byte ptr [esp + 04Ch]
add esp, 020h
test al, al
je short loc_705986
mov ecx, dword ptr [edi + 028h]
push ecx
lea ecx, [edi + 8]
call near ptr _ZN13CShadowCamera8SetLightEP7RpLight
loc_705986:
pop edi
mov eax, esi
pop esi
add esp, 018h
ret 0Ch
.text ends
end
